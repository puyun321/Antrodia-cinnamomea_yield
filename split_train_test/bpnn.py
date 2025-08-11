# -*- coding: utf-8 -*-
"""
Created on Fri Mar  4 14:35:55 2022

@author: steve
"""

import pandas as pd
import numpy as np

#%%
training_input=pd.read_excel("D:/research/牛樟芝成分分析/B71/training_data.xlsx",sheet_name="training_input",engine='openpyxl',index_col=0)
training_output=pd.read_excel("D:/research/牛樟芝成分分析/B71/training_data.xlsx",engine='openpyxl',sheet_name="training_output",index_col=0)
testing_input=pd.read_excel("D:/research/牛樟芝成分分析/B71/training_data.xlsx",engine='openpyxl',sheet_name="testing_input",index_col=0)
testing_output=pd.read_excel("D:/research/牛樟芝成分分析/B71/training_data.xlsx",engine='openpyxl',sheet_name="testing_output",index_col=0)

#%%
import os
os.chdir("D:/research/牛樟芝成分分析/")
# from anfis import AnFISLayer
import keras.backend as K
import tensorflow as tf
from keras.models import Sequential
from keras.layers import Dense, Flatten
from keras.optimizers import adam_v2
from keras.callbacks import EarlyStopping
from keras.callbacks import ModelCheckpoint
from keras.models import load_model
from keras import regularizers

#%%
K.clear_session()
# Create the model
input_shape = (training_input.shape[0], training_input.shape[1])
model = Sequential()
# model.add(Dense(50, activation='relu',input_shape=input_shape))
model.add(Dense(10, activation='relu',input_shape=input_shape))
model.add(Dense(1, activation='relu'))

# Compile the model,input_shape=input_shape))
learning_rate=1e-4
adam = adam_v2.Adam(learning_rate=learning_rate)
model.compile(optimizer=adam,loss="mse")

earlystopper = EarlyStopping(monitor='val_loss', patience=100, verbose=0)    
save_path="D:/research/牛樟芝成分分析/B71/model/bp_10.hdf5"
checkpoint =ModelCheckpoint(save_path,save_best_only=True)
callback_list=[earlystopper,checkpoint]        
model.fit(training_input, training_output, epochs=100, batch_size=1,validation_split=0.1,callbacks=callback_list,shuffle=True)

#%%
def denormalize(df,df2):
    denorm_array = np.asarray(df.copy()); norm =np.asarray(df2.copy())
    if type(df)==pd.Series:
        max_value = denorm_array.max()
        min_value = denorm_array.min()
        norm = (norm* (max_value - min_value))+ min_value        
    else:
        for i,_ in enumerate(df.iloc[0,:]):
            max_value = denorm_array[:,i].max()
            min_value = denorm_array[:,i].min()
            if len(df.iloc[0,:])==1:
                norm = (norm* (max_value - min_value))+ min_value     
            else:
                norm[:,i] = (norm[:,i]* (max_value - min_value))+ min_value
    return norm

model=load_model(save_path, custom_objects={'tf': tf}) 

pred_train=model.predict(training_input,batch_size=1)
pred_test=(model.predict(testing_input,batch_size=1))

#%%
writer = pd.ExcelWriter('D:/research/牛樟芝成分分析/B71/result/bpnn_performance.xlsx' , engine='xlsxwriter')

pd.DataFrame(training_output).to_excel(writer,sheet_name="obs_training")
pd.DataFrame(testing_output).to_excel(writer,sheet_name="obs_testing")
pd.DataFrame(pred_train).to_excel(writer,sheet_name="pred_train")
pd.DataFrame(pred_test).to_excel(writer,sheet_name="pred_test")
writer.save()
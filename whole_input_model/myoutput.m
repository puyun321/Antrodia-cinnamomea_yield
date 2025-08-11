 
function stop = myoutput(x,~,state) 
stop = false; 
if state == 'iter' 
disp([' x = ',num2str(x)]); 
end 
end
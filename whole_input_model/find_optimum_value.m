options = optimset('OutputFcn', @myoutput,'PlotFcns',@optimplotfval,'Display','iter');
[x,fval,exitflag,output] =fminsearchbnd(@f2,[0 0 0 0 0 0 0],[0 0 0 0 0 0 0],[0 1 1 0 0 0 1],options);

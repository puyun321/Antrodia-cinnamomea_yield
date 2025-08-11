options = optimset('OutputFcn', @myoutput,'PlotFcns',@optimplotfval,'Display','iter');
% [x,fval,exitflag,output] =fminsearchbnd(@f4,[0.5 0.6 0.5 0.5 0.5 0.3529 0.24],[0.5 0.4286 0.5 0.5 0.5 0.2143 0.1364],[0.5 1 0.5 0.5 0.5 1 1],options);
% [x,fval,exitflag,output] =fminsearchbnd(@f4,[0.5 0.6 0.5 0.5 0.5 0.5 0.5],[0.5 0.6 0.5 0.5 0.5 0.5 0.5],[0.5 1 0.5 0.5 0.5 1 1],options);
[x,fval,exitflag,output] =fminsearchbnd(@f4,[0.5 0.3 0.5 0.5 0.5 0 0],[0.5 0 0.5 0.5 0.5 0 0],[0.5 1 0.5 0.5 0.5 1 1],options);


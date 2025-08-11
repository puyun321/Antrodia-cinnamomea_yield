function annpredict=f2(x)
out_fis=readfis('out_fis.fis');
annpredict=-evalfis([x(1) x(2) x(3) x(4) x(5) x(6) x(7)],out_fis);
end
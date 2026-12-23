class R;
  extern task t(input int a = 1, output int o);
endclass
task R::t(input int a, output int o); o = a; endtask

interface ifc;
  task t0(); endtask
  task t(input int a); endtask
  task t2(input int a, input int b); endtask
  task td(input int a = 3); endtask
  task t3(input int a = 1, input int b = 2); endtask
  function void vf(input int a); endfunction
  function int f(input int a); return a; endfunction
endinterface
module o;
  task t0(); endtask
  task t(input int a); endtask
  task t2(input int a, input int b); endtask
  task td(input int a = 3); endtask
  task t3(input int a = 1, input int b = 2); endtask
  function void vf(input int a); endfunction
  function int f(input int a); return a; endfunction
endmodule
module n;
  o w();
  task t0(); endtask
  task t(input int a); endtask
  task t2(input int a, input int b); endtask
  task td(input int a = 3); endtask
  task t3(input int a = 1, input int b = 2); endtask
  function void vf(input int a); endfunction
  function int f(input int a); return a; endfunction
endmodule
module m;
  n v();
  task t0(); endtask
  task t(input int a); endtask
  task t2(input int a, input int b); endtask
  task td(input int a = 3); endtask
  task t3(input int a = 1, input int b = 2); endtask
  function void vf(input int a); endfunction
  function int f(input int a); return a; endfunction
endmodule
module pm(ifc p);
  int z;
  initial begin
    
  end
endmodule
class C;
  task t0(); endtask
  task t(input int a); endtask
  task t2(input int a, input int b); endtask
  task td(input int a = 3); endtask
  task t3(input int a = 1, input int b = 2); endtask
  function void vf(input int a); endfunction
  function int f(input int a); return a; endfunction
endclass
class D extends C;
  task run();
    begin int y; y = super.f(1); end
  endtask
endclass
module top;
  m u();
  m ua[2]();
  ifc i();
  pm pp(.p(i));
  C c = new;
  int y;
  if (1) begin : g
  task t0(); endtask
  task t(input int a); endtask
  task t2(input int a, input int b); endtask
  task td(input int a = 3); endtask
  task t3(input int a = 1, input int b = 2); endtask
  function void vf(input int a); endfunction
  function int f(input int a); return a; endfunction
  end
  for (genvar k = 0; k < 2; k++) begin : ga
  task t0(); endtask
  task t(input int a); endtask
  task t2(input int a, input int b); endtask
  task td(input int a = 3); endtask
  task t3(input int a = 1, input int b = 2); endtask
  function void vf(input int a); endfunction
  function int f(input int a); return a; endfunction
  end
  initial begin
    
  end
endmodule

interface ifc;
  int pa[4];
  function automatic void f(int k);
    for (int i = 0; i < 2; i++) begin int cur; cur++; end
  endfunction
endinterface
module top; endmodule

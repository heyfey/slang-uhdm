// two calls of one function in one module, different actuals
module dut (output logic [3:0] y, z);
  function automatic logic [3:0] f(int unsigned v);
    logic [7:0] t;
    t = v;
    return t[6:3];
  endfunction
  assign y = f(8'hA5);
  assign z = f(8'h5A);
endmodule

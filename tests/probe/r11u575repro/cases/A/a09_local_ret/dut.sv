// pass 575 grid A cell a09_local_ret
module sub #(parameter int S = 1)();
  function automatic [2:0] F(input [2:0] d);
    logic [2:0] t;
    t = 0;
    t[1] = d[0];
    return t;
  endfunction
  localparam [2:0] C = F(3'b101);
endmodule
module dut();
  sub u();
endmodule

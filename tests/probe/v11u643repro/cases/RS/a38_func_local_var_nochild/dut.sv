module mid #(parameter int unsigned W = 9) (input logic [9:0] d, output logic wr);
  function automatic logic f(input logic [9:0] a);
    logic [W:0] t;
    t = a;
    return t[0];
  endfunction
  assign wr = f(d);
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule

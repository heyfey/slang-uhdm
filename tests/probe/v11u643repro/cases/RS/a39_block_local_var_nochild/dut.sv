module mid #(parameter int unsigned W = 9) (input logic [9:0] d, output logic wr);
  logic r;
  always_comb begin : b
    logic [W:0] t;
    t = d;
    r = t[0];
  end
  assign wr = r;
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule

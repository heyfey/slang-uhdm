module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output logic wr);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [W:0] v;
    assign v = d;
  end
  assign wr = d[0];
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule

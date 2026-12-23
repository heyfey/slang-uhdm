interface bus_if #(parameter logic [7:0] W = 3);
  logic [W:0] q;
endinterface
module mid #(parameter int unsigned W = 9) (input logic [W:0] d, output logic wr);
  bus_if b ();
  assign b.q = d[3:0];
  assign wr = b.q[0];
endmodule
module dut (input logic [9:0] d, output logic wr);
  mid u_mid (.*);
endmodule

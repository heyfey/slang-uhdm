module dut(input logic [5:0] r, input logic [6:0] i, output logic [63:0] o [3]);
  localparam int unsigned Pad = 51;
  for (genvar k = 0; k < 3; k++) begin : g
    child u_c (.data_i({i, {Pad{1'b0}}, r}), .data_o(o[k]));
  end
endmodule
module child(input logic [63:0] data_i, output logic [63:0] data_o);
  assign data_o = data_i;
endmodule

module core #(parameter int W = 8) (output logic [W-1:0] o);
  localparam int Rot [2] = '{0, W};
  assign o = Rot[1];
endmodule
module top(output logic [7:0] o);
  core #(.W(8)) u(.o);
endmodule

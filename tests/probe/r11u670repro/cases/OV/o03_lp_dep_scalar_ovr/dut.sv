module core #(parameter int W = 8) (output logic [W-1:0] o);
  localparam logic [W-1:0] RC = 8'h82;
  assign o = RC;
endmodule
module top(output logic [7:0] o);
  core #(.W(8)) u(.o);
endmodule

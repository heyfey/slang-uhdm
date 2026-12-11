module top (output logic [3:0] o);
  localparam logic [5:0] EA = {2'b01, 4'd3};
  assign o = EA[3:0];
endmodule

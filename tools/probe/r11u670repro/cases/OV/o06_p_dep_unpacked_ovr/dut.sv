module core #(parameter int W = 8, parameter logic [W-1:0] RC [2] = '{8'h01, 8'h82}) (output logic [W-1:0] o);
  assign o = RC[1];
endmodule
module top(output logic [7:0] o);
  core #(.W(8)) u(.o);
endmodule

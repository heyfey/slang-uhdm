module core #(parameter int W = 8, parameter logic [W-1:0] RC [2] = '{default: 1'b1}) (output logic [W-1:0] o);
  assign o = '0;
endmodule
module top(output logic [7:0] o);
  core #(.W(8)) u(.o);
endmodule

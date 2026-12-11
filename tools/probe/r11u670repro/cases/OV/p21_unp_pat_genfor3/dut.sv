module core #(parameter int W = 8) (output logic [W-1:0] o);
  localparam logic [W-1:0] RC [2] = '{default: 1'b1};
  assign o = '0;
endmodule
module top(output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    core #(.W(8)) u(.o(o[i]));
  end
endmodule

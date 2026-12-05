module c #(parameter logic [1:0][7:0] P = '{8'd1, 8'd2}) (output logic [7:0] o);
  assign o = P[0];
endmodule
module dut (output logic [7:0] o);
  localparam logic [1:0][7:0] Q = '{8'd7, 8'd9};
  c #(.P(Q)) u (.o(o));
endmodule

interface ifG7;
  parameter P = 3'b101;
  logic [P:0] d;
endinterface
module subG7 (ifG7 i, output logic [7:0] o);
  assign o = 8'(i.d);
endmodule
module mG7 (output logic [7:0] o);
  ifG7 u();
  subG7 s (.i(u), .o(o));
endmodule

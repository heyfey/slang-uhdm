module sub;
  var reg rx;
endmodule
module top(output logic z);
  sub u();
  assign z = u.rx;
endmodule

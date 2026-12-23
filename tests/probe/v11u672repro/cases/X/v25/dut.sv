module top(output logic o);
  string s;
  initial o = s.len[0] ^ s.len[1];
endmodule

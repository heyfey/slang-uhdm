module m #(parameter [7:0] P = 8'h00) (output logic o);
  assign o = 1'b0;
endmodule
module top(output logic [9:0] o);
  m #(.P({2{4'b1?0x}}))        u0(.o(o[0]));
  m #(.P({4'h3, 4'b??11}))     u1(.o(o[1]));
  m #(.P({4'hx, 4'h3}))        u2(.o(o[2]));
  m #(.P({{2'b1z}, {2{3'o?}}})) u3(.o(o[3]));
  m #(.P({8'hz5, 4'b1???}))    u4(.o(o[4]));
  m #(.P({2'b0?}))             u5(.o(o[5]));
  m #(.P({4'b1???, 4'd9}))     u6(.o(o[6]));
  m #(.P({4'h3, 4'h4}))        u7(.o(o[7]));
  m #(.P(8'b1???_0000))        u8(.o(o[8]));
  m #({4'b?1?1, 4'b0000})      u9(.o(o[9]));
endmodule

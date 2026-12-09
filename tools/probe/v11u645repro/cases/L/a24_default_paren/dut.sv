module top(output logic [3:0] o);
  let F(x = 1) = x;
  assign o = F();
endmodule

module top(output logic [3:0] o);
  let F(x = 1) = x + 1;
  assign o = F;
endmodule

module top #(parameter P = 'hABC, parameter Q = 'b110) (output wire [39:0] o1, o2, o3);
  assign o1 = P;
  assign o2 = Q;
  assign o3 = P;
endmodule

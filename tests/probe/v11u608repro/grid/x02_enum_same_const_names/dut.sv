module a (output logic [1:0] o);
  typedef enum logic [1:0] { X0, X1 } e_t;
  e_t v; assign v = X1; assign o = v;
endmodule
module b (output logic [1:0] o);
  typedef enum logic [1:0] { X0 = 2, X1 = 3 } e_t;
  e_t v; assign v = X1; assign o = v;
endmodule
module top (output logic [1:0] p, q); a u(.o(p)); b w(.o(q)); endmodule

typedef enum logic [7:0] {U0 = 8'h3c, U1} u_t; u_t uv;
module top(output logic [7:0] o);
  assign o = uv;
endmodule

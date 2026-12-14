package p;
  typedef enum logic [1:0] {M0, M1, M2} m_e;
  typedef struct packed { logic [7:0] a; m_e md; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, md: M2}, '{a: 8'h3, md: M1}};
endpackage
module dut #(parameter p::s_t X [2] = p::CC) (output logic [1:0] o);
  assign o = X[0].md;
endmodule

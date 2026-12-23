package pk;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  localparam logic [3:0] LP = 4'h5;
  typedef struct packed { logic [3:0] a; logic [1:0] b; logic [1:0] c; } s_t;
  parameter s_t SV = '{a: 4'h3, b: 2'b01, c: 2'b10};
  typedef bit [7:0] b8_t;
endpackage
module ch #(parameter bit [7:0] R = '0) (output logic [7:0] q);
  assign q = R;
endmodule
module dut #(parameter pk::s_t PP = '0) (output logic [7:0] o);
  ch #(.R(pk::SV)) c0 (.q(o));
endmodule

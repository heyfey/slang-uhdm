package pk;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  localparam logic [3:0] LP = 4'h5;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t SV = '{default: 4'h7};
  typedef struct packed { s_t x; logic [3:0] y; } w_t;
  parameter w_t SW = '{x: '{a: 4'h3, b: 4'hC}, y: 4'h1};
  parameter s_t SA [2] = '{'{a: 4'h1, b: 4'h2}, '{a: 4'h3, b: 4'hC}};
  typedef bit [7:0] b8_t;
endpackage
module ch #(parameter bit [1:0][3:0] R = '0) (output logic [7:0] q);
  assign q = R;
endmodule
module dut #(parameter pk::s_t PP = '{a: 4'h3, b: 4'hC}) (output logic [7:0] o);
  for (genvar j = 0; j < 3; j++) begin : gl
    ch #(.R(pk::SV)) c0 (.q());
  end
  assign o = '0;
endmodule

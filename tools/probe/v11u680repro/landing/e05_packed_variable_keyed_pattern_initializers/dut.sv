module top #(parameter P = 8'h3C)(output logic [31:0] o);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  logic [3:0][7:0] v0 = '{default: 8'hA5};
  logic [1:0][3:0] v1 = '{0: 4'h1, 1: 4'h2};
  logic [1:0][3:0] v2 = '{default: '1};
  bit [3:0][7:0] v3 = '{default: 0};
  logic [7:0] v4 = '{default: 1'b1};
  logic [1:0][7:0] v5 = '{default: P};
  logic [1:0][7:0] v6 = '{8'h12, 8'h34};
  s_t v7 = '{a: 4'h1, b: 4'h2};
  s_t v8 = '{default: 4'h3};
  logic [1:0][1:0][3:0] v9 = '{default: '{default: 4'h5}};
  logic [1:0][7:0] v10 = '{1: 8'h01, default: 8'hFF};
  logic signed [1:0][7:0] v11 = '{default: -8'sd2};
  assign o = v0 ^ {v1, v2, v3[1:0]} ^ {v4, v5, v6[0]} ^ {v7, v8, v9} ^ {v10, v11};
endmodule

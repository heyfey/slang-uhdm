module top #(parameter type T = logic [1:0])(input logic [3:0] i, output logic [3:0] o);
  typedef logic [3:0] n_t;
  typedef n_t a_t;
  typedef n_t [1:0] b_t;
  typedef b_t [2:0] c_t;
  typedef enum logic [1:0] { E0, E1 } e_t;
  typedef e_t ea_t;
  typedef e_t [1:0] eb_t;
  typedef T t_t;
  typedef T [1:0] t2_t;
  typedef t2_t [1:0] t3_t;
  a_t s1;
  b_t s2;
  c_t s3;
  ea_t s4;
  eb_t s5;
  a_t [1:0] s6;
  b_t s7 [1:0];
  t_t s8;
  t2_t s9;
  t3_t s10;
  wire a_t w1;
  wire b_t w2;
  wire t2_t w3;
  assign w1 = i;
  assign w2 = {i, i};
  assign w3 = i;
  always_comb begin
    s1 = w1; s2 = w2; s3 = {s2, s2, s2}; s4 = E1; s5 = eb_t'({E0, E1});
    s6 = s2; s7[0] = s2; s7[1] = s2; s8 = i[1:0]; s9 = w3; s10 = {s9, s9};
  end
  assign o = s1 ^ s3[2][1] ^ {s8, s9[0]} ^ s10[1];
endmodule

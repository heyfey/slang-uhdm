module a12_struct_member #(parameter int P = 3) ();
  typedef struct { logic [3:0] f [P]; int g; } s_t;
  s_t s;
  struct { logic [1:0] h [P+1]; } s2;
  s_t sa [P];
endmodule

module top;
  typedef struct packed { logic x; } s1_t;
  typedef struct packed { logic y; } s2_t;
  typedef enum logic {E0} e1_t;
  initial begin
    if (type(s1_t) == type(s2_t)) $stop;
    if (type(e1_t) == type(logic)) $stop;
    if (type(real) == type(real)) $stop;
  end
endmodule

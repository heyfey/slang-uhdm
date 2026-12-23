package p;
typedef enum {E0, E1} e_t;
class c;
  e_t ee[4];
  int r;
  virtual function int f(int j, int k);
    if (ee[j].name() == "E0") r = 1;
    return 0;
  endfunction
endclass
endpackage
module top; endmodule

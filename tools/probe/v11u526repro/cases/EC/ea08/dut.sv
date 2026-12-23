// bit'() and logic'() of 1-bit enums
module top(output logic o);
  typedef enum bit { A = bit'(0), B = bit'(3) } e_t;
  typedef enum logic { L0 = logic'(1), L1 = logic'(0) } l_t;
  e_t e;
  l_t l;
  assign e = B;
  assign l = L0;
  assign o = e ^ l;
endmodule

package p;
  typedef enum bit [1:0] {SEV_INFO, SEV_WARN, SEV_ERR} sev_t;
  function int g(sev_t s);
    return 1;
  endfunction
endpackage
program prg;
  p::sev_t s;
  int k;
  initial case (s) p::SEV_WARN: k = 1; default: k = 0; endcase
endprogram
module top;
  prg u();
endmodule

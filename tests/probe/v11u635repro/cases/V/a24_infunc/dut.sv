package p;
typedef struct packed { logic [3:0] a; logic b; } st_t;
st_t word;
endpackage
module top(output logic [4:0] o);
  import p::word;
  function automatic logic [4:0] f();
    return word;
  endfunction
  assign o = f();
endmodule

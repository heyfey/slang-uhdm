typedef struct packed { logic y; bit x; } T;
function automatic logic f;
  input T e;
  f = e.y;
endfunction
module m (input T i, output logic o);
  assign o = f(i);
endmodule

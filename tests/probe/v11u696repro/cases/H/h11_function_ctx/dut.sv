interface fi; logic [3:0] v; endinterface
module top #(parameter int P = 1) (input logic [3:0] d, output logic y);
  fi r [3] ();
  assign r[P].v = d;
  function automatic logic f();
    return r[P].v[0];
  endfunction
  assign y = f();
endmodule

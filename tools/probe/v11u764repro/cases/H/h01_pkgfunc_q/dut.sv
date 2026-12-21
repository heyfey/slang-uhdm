package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
package q;
  function automatic logic [3:0] f();
    return pk::SD + pk::SO;
  endfunction
endpackage
module top(output logic [3:0] o);
  assign o = q::f();
endmodule

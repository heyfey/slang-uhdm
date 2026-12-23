package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
module top(output logic [3:0] o);
  class C;
    function logic [3:0] f();
      return pk::SD + pk::SO;
    endfunction
  endclass
  initial begin
    C c = new;
    o = c.f();
  end
endmodule

module top(output logic [3:0] o);
  function automatic logic [3:0] fn();
    begin
    enum logic [1:0] {KA, KB} [1:0] ev;
    ev = '1;
    return ev;
    end
  endfunction
  assign o = fn();
endmodule

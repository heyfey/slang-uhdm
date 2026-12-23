module dut(input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    struct packed {logic [1:0] a; logic b;} e;
    logic [2:0] r;
    r = 3'b0;
    begin
      e.a[0] = v[1];
      if (e != '0) r = 3'b1;
    end
    return r;
  endfunction
  assign o = f(d);
endmodule

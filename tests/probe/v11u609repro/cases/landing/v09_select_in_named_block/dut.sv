module dut (input logic [7:0] d, output logic [2:0] o);
  function automatic logic [2:0] f(input logic [7:0] v);
    logic [2:0] e;
    logic [2:0] r;
    e = 3'b0;
    r = 3'b0;
    begin : prep
      e[1:0] = v[1:0];
    end
    if (e != 3'b0) r = e;
    return r;
  endfunction
  assign o = f(d);
endmodule

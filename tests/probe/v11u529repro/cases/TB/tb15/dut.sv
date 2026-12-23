module top(input logic [1:0] sel, output logic [7:0] o);
  typedef logic [7:0] tab_t [4];
  function static logic [7:0] pick(input logic [1:0] s);
    tab_t t;
    logic [7:0] dummy;
    t[0] = 8'hA1; t[1] = 8'hB2; t[2] = 8'hC3; t[3] = 8'hD4;
    begin : inner
      tab_t u;
      u = t;
      dummy = u[s];
    end
    return dummy;
  endfunction
  assign o = pick(sel);
endmodule

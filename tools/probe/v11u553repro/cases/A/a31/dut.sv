// typed localparam and parameter of the select-built call, read by assigns
module dut (output logic [3:0] y, output logic [3:0] z);
  function automatic logic [3:0] f(logic [3:0] g);
    logic [3:0] d;
    d[3:2] = g[1:0];
    d[1:0] = g[3:2];
    return d;
  endfunction
  localparam logic [3:0] LP = f(4'b0001);
  parameter logic [3:0] PP = f(4'b0010);
  assign y = LP;
  assign z = PP;
endmodule

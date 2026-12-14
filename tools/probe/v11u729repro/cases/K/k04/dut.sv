module dut #(
  parameter logic [31:0] G [1:0][0:1] = '{default: 5}
) (input logic [2:0] id_i, output logic [3:0] s);
  function automatic logic [31:0] build();
    logic [31:0] ret = '0;
    for (int unsigned i = 0; i < 2; ++i)
      ret[G[i][0]] = G[i][1][0];
    return ret;
  endfunction
  localparam logic [31:0] T = build();
  assign s = T[id_i];
endmodule

module top(input logic [1:0] sel, output logic [3:0] o, output logic [3:0] p);
  typedef bit [3:0] asc_t [0:3];
  function logic [3:0] fs(input logic [1:0] s);
    asc_t t;
    t[0] = 4'd3; t[1] = 4'd5; t[2] = 4'd7; t[3] = 4'd9;
    fs = t[s];
  endfunction
  generate if (1) begin : g
    function automatic logic [3:0] fg(input logic [1:0] s);
      asc_t t;
      t[0] = 4'd1; t[1] = 4'd2; t[2] = 4'd3; t[3] = 4'd4;
      return t[s];
    endfunction
    assign p = fg(sel);
  end endgenerate
  assign o = fs(sel);
endmodule

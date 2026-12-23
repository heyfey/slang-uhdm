module dut (input logic [2:0] id_i, output logic [3:0] s);
  typedef logic [3:0] ent_t;
  typedef ent_t [7:0] map_t;
  function automatic map_t build(input int unsigned sel);
    map_t ret = '0;
    for (int unsigned i = 0; i < 2; ++i) begin
      case (sel)
        0: ret[1] = 4'd1;
        1: ret[2] = 4'd2;
        default: ret[3] = 4'd3;
      endcase
    end
    return ret;
  endfunction
  localparam map_t T = build(5);
  assign s = T[id_i];
endmodule

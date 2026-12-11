class C #(type T = int);
  function int f();
    if (type(T) == type(int)) return 1;
    return 0;
  endfunction
endclass
module top #(parameter type T = logic [11:0]) (output logic [3:0] o, output logic [3:0] p);
  function automatic int g();
    case (type(T))
      type(int): return 1;
      type(logic [11:0]): return 2;
      type(bit [3:0]), type(byte): return 3;
      default: return 0;
    endcase
  endfunction
  always_comb begin
    o = (type(T) == type(int)) ? 4'd1 : 4'd0;
    case (type(T))
      type(logic [11:0]): begin
        case (type(int))
          type(int): p = 4'd2;
          default: p = 4'd3;
        endcase
      end
      default: p = 4'd0;
    endcase
  end
endmodule

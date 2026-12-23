package pk;
  typedef bit [31:0] f_t;
  parameter int N = 17;
  parameter f_t E = (1 << N);
  parameter f_t C = E + 2;
endpackage
package q;
  import pk::*;
  class c;
    function int f(int w);
      case (w)
        C: return 1;
        default: return 0;
      endcase
    endfunction
  endclass
endpackage
module dut(output int o);
  import q::*;
  assign o = 1;
endmodule

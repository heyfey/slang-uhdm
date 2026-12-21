package p;
  class fld;
    function string get_access(int m);
      return "RO";
    endfunction
  endclass
  class reg_c;
    fld m_fields[$];
    function string acc(int map);
      bit is_R;
      foreach (m_fields[i]) begin
        case (m_fields[i].get_access(map))
          "RO": is_R = 1;
        endcase
      end
      return "";
    endfunction
  endclass
endpackage
import p::*;
module top;
endmodule

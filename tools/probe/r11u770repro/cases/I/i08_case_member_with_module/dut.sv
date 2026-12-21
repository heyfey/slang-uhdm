package p;
  class fld;
    string nm;
    function string get_access(int m);
      return "RO";
    endfunction
  endclass
  class reg_c;
    fld m_fields[$];
    extern function string acc(int map);
  endclass
  function string reg_c::acc(int map);
    bit is_R;
    foreach (m_fields[i]) begin
      case (m_fields[i].nm)
        "RO": is_R = 1;
      endcase
    end
    return "";
  endfunction
endpackage
import p::*;
module top;
endmodule

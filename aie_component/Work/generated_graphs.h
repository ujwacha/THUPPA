/**<!--
* Copyright (C) 2024 - 2026 Advanced Micro Devices, Inc.
* Auto-generated graph class
* -->*/

#ifndef __GENERATED_GRAPH_CLASS_H__
#define __GENERATED_GRAPH_CLASS_H__

#include "aeg_baremetal_api.h"
#if defined(__AIESIM__) || defined(__ADF_FRONTEND__)
#include "aeg_baremetal_graph_sim_base.h"
#endif
#ifndef AbrGraph
#define AbrGraph BaremetalGraph
#endif

class GmioApiImpl;
class ExternalBufferApiImpl;
class RtpApiImpl;
class SharedBufferApiImpl;

namespace aeg {
struct mygraph {};
}

template<typename GraphTag>
struct AEGGraph;

class aeg_mygraph : public AbrGraph {
public:
    aeg::detail::OutputPLIO tempout0;
    aeg::detail::InputPLIO tempin0;
    aeg::detail::OutputPLIO tempout1;
    aeg::detail::InputPLIO tempin1;
    aeg::detail::OutputPLIO tempout2;
    aeg::detail::InputPLIO tempin2;
    aeg::detail::OutputPLIO tempout3;
    aeg::detail::InputPLIO tempin3;
    aeg::detail::OutputPLIO tempout4;
    aeg::detail::InputPLIO tempin4;
    aeg::detail::OutputPLIO tempout5;
    aeg::detail::InputPLIO tempin5;
    aeg::detail::OutputPLIO tempout6;
    aeg::detail::InputPLIO tempin6;
    aeg::detail::OutputPLIO tempout7;
    aeg::detail::InputPLIO tempin7;
    aeg::detail::OutputPLIO tempout8;
    aeg::detail::InputPLIO tempin8;
    aeg::detail::OutputPLIO tempout9;
    aeg::detail::InputPLIO tempin9;
    aeg::detail::OutputPLIO tempout10;
    aeg::detail::InputPLIO tempin10;
    aeg_mygraph(const std::string& graphName = "mygraph") 
        : AbrGraph(graphName),
          tempout0("mygraph.tempout0",
            this->getGraphImpl()
            ),
          tempin0("mygraph.tempin0",
            this->getGraphImpl()
            ),
          tempout1("mygraph.tempout1",
            this->getGraphImpl()
            ),
          tempin1("mygraph.tempin1",
            this->getGraphImpl()
            ),
          tempout2("mygraph.tempout2",
            this->getGraphImpl()
            ),
          tempin2("mygraph.tempin2",
            this->getGraphImpl()
            ),
          tempout3("mygraph.tempout3",
            this->getGraphImpl()
            ),
          tempin3("mygraph.tempin3",
            this->getGraphImpl()
            ),
          tempout4("mygraph.tempout4",
            this->getGraphImpl()
            ),
          tempin4("mygraph.tempin4",
            this->getGraphImpl()
            ),
          tempout5("mygraph.tempout5",
            this->getGraphImpl()
            ),
          tempin5("mygraph.tempin5",
            this->getGraphImpl()
            ),
          tempout6("mygraph.tempout6",
            this->getGraphImpl()
            ),
          tempin6("mygraph.tempin6",
            this->getGraphImpl()
            ),
          tempout7("mygraph.tempout7",
            this->getGraphImpl()
            ),
          tempin7("mygraph.tempin7",
            this->getGraphImpl()
            ),
          tempout8("mygraph.tempout8",
            this->getGraphImpl()
            ),
          tempin8("mygraph.tempin8",
            this->getGraphImpl()
            ),
          tempout9("mygraph.tempout9",
            this->getGraphImpl()
            ),
          tempin9("mygraph.tempin9",
            this->getGraphImpl()
            ),
          tempout10("mygraph.tempout10",
            this->getGraphImpl()
            ),
          tempin10("mygraph.tempin10",
            this->getGraphImpl()
            ) {}
};

template<>
struct AEGGraph<aeg::mygraph> : aeg_mygraph {
    using aeg_mygraph::aeg_mygraph;
};


#endif // __GENERATED_GRAPH_CLASS_H__

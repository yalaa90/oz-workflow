package com.production.manager.infrastructure.persistence.mapper;

import com.production.manager.domain.model.ActualProduction;
import com.production.manager.infrastructure.persistence.entity.ActualProductionJpa;
import com.production.manager.infrastructure.persistence.entity.MachineJpa;
import com.production.manager.infrastructure.persistence.entity.OperationJpa;
import com.production.manager.infrastructure.persistence.entity.ShiftJpa;
import com.production.manager.infrastructure.persistence.entity.WorkOrderJpa;
import com.production.manager.infrastructure.persistence.entity.WorkerJpa;
import java.util.UUID;
import javax.annotation.processing.Generated;
import org.springframework.stereotype.Component;

@Generated(
    value = "org.mapstruct.ap.MappingProcessor",
    date = "2026-07-12T20:54:18+0300",
    comments = "version: 1.6.3, compiler: javac, environment: Java 25.0.3 (Ubuntu)"
)
@Component
public class ActualProductionPersistenceMapperImpl implements ActualProductionPersistenceMapper {

    @Override
    public ActualProduction toDomain(ActualProductionJpa jpa) {
        if ( jpa == null ) {
            return null;
        }

        ActualProduction actualProduction = new ActualProduction();

        actualProduction.setWorkOrderId( jpaWorkOrderId( jpa ) );
        actualProduction.setOperationId( jpaOperationId( jpa ) );
        actualProduction.setShiftId( jpaShiftId( jpa ) );
        actualProduction.setWorkerId( jpaWorkerId( jpa ) );
        actualProduction.setMachineId( jpaMachineId( jpa ) );
        actualProduction.setId( jpa.getId() );
        actualProduction.setCreatedAt( jpa.getCreatedAt() );
        actualProduction.setUpdatedAt( jpa.getUpdatedAt() );
        actualProduction.setProducedDate( jpa.getProducedDate() );
        actualProduction.setQuantityProduced( jpa.getQuantityProduced() );
        actualProduction.setQuantityScrapped( jpa.getQuantityScrapped() );
        actualProduction.setGoodQuantity( jpa.getGoodQuantity() );
        actualProduction.setCycleTimeMinutes( jpa.getCycleTimeMinutes() );

        return actualProduction;
    }

    @Override
    public ActualProductionJpa toJpa(ActualProduction domain) {
        if ( domain == null ) {
            return null;
        }

        ActualProductionJpa.ActualProductionJpaBuilder actualProductionJpa = ActualProductionJpa.builder();

        actualProductionJpa.producedDate( domain.getProducedDate() );
        actualProductionJpa.quantityProduced( domain.getQuantityProduced() );
        actualProductionJpa.quantityScrapped( domain.getQuantityScrapped() );
        actualProductionJpa.goodQuantity( domain.getGoodQuantity() );
        actualProductionJpa.cycleTimeMinutes( domain.getCycleTimeMinutes() );

        return actualProductionJpa.build();
    }

    private UUID jpaWorkOrderId(ActualProductionJpa actualProductionJpa) {
        WorkOrderJpa workOrder = actualProductionJpa.getWorkOrder();
        if ( workOrder == null ) {
            return null;
        }
        return workOrder.getId();
    }

    private UUID jpaOperationId(ActualProductionJpa actualProductionJpa) {
        OperationJpa operation = actualProductionJpa.getOperation();
        if ( operation == null ) {
            return null;
        }
        return operation.getId();
    }

    private UUID jpaShiftId(ActualProductionJpa actualProductionJpa) {
        ShiftJpa shift = actualProductionJpa.getShift();
        if ( shift == null ) {
            return null;
        }
        return shift.getId();
    }

    private UUID jpaWorkerId(ActualProductionJpa actualProductionJpa) {
        WorkerJpa worker = actualProductionJpa.getWorker();
        if ( worker == null ) {
            return null;
        }
        return worker.getId();
    }

    private UUID jpaMachineId(ActualProductionJpa actualProductionJpa) {
        MachineJpa machine = actualProductionJpa.getMachine();
        if ( machine == null ) {
            return null;
        }
        return machine.getId();
    }
}
